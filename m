Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300259;
	b=TVW2Kvg0eSqPTaH5FAsguZGIJgU2Zf53HcS+sHHvx9+CqqkAVj302ve0rQpxlu143bEY
	 7y0yhY4xvVlZQ+49iC6P+Gfdi/s7Nx9QLpHRdL5h0SmHRZdB7KoWCUwWXshrCc6Ft7GnV
	 vrI5Vo2nPSGfXUMUn7QBrJxNBBjoe1hG3LKI/jJZKe4UoJOXHOfZyByCiicL70MRxF6pI
	 VXmZ9KiRQfRPjLRhx5+Svb6I//AfZH607fvGPHvsFOdNb1vnq7DmSIkr1PRP4cAWYgMbX
	 i2lGlZHZ/5JcV4p7CVvnxdilx4R/pyx3odLEv7nmvtOTeLOhahBNHGci8xrvPRJOv/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300259;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1U+FIuLsN6f/YyL6nWlfJwDpfTKtWC7TrYtALO2tOKU=;
	b=v6kZz+0GPlQWUYqbpbgfL9vw26Z+36uMgm8r81DeVv8GMZ6ZdyrOWKFZfcasdtTFEgC3
	 pNAocIC5yAhpHvC0lepcLCZ6j+R/1P2ghQ1hVoWZn2p6Isy/m47TC2YtNRdDiMwQ6OB8M
	 vbmgP3eYv5QEJoHTrvjuK0bEbKlNa1Pc0MwvZPrSXhydw+kYlISdCu9rmcNR+75RoEw9O
	 +aX97MvoYGAPrni+mSgr64n5DhWkXApG3ORiybW7yu/cAIp9Tx8cPkUAg/CSLvosTt3Q/
	 18LrCtIaalIzHa2xdz5CQUpXsxlqihaRVHGos8i0XEl9apswGuQfgARKts0bt3XEnwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dx0P/nsK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8A6606A686
	for <syzbot@lists.linux.dev>; Thu,  3 Dec 2026 12:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dx0P/nsK
Received: by smtp.kernel.org (Postfix)
	id 3FEBD1F00896; Thu,  3 Dec 2026 12:17:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796300259;
	b=IowCymNFwm83k2wNAy3wluU9f/2d3euhCpnxSp7X3oAZu1DcNLo5eyvb4ChGxnxUU2Vm
	 3URaSMDwSzKjDnF/Qj3/tYaTyeUhcSed/yfOuIyDg9Z+R8TNj06Bi8IqcdCFB15/zMMMi
	 lA9epqrtXiFR8ndjn617gaieuGlAm3yJuX4GLIe62tUW6Zz96GGeBPXLvXUJ5s56aF518
	 Oj1mZ5Pe8j7nuX4GEwTkPifZHuL/witPQGFyRdCvvveAg1+7QQTPKz5nOUrbiQxaiMKL/
	 MAKK6i8d+OJFNG+ulsCI1atYNhzcPykT14s6rEyW9/v1G+D97Hn13khPQCE1EQrOj3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796300259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1U+FIuLsN6f/YyL6nWlfJwDpfTKtWC7TrYtALO2tOKU=;
	b=tqQw6oF4o/0zGxOQiSDRSgBSYzWkvfOKjvezazN1NwFvuQrJkZI4cAcWvxbreApDsqar
	 5t3o3k7/VgnNdWnCyTY+Vac1XPobsP63SfMkAoAz6xy5h5Y/RCHIi95exOnwpFAfTNy9f
	 YLAMvgvDMlhdF0bKriztZvmamsRbwCdY1Nucj3JO1vp9sPJ9D1RIWdDYHejkTGkpoL+aU
	 /jUUGnSBGNM7lW9C2lR38nmrDgDRlB2pfPt2nFQzTeKyJpmOCZgKh/zde5SbQfBGvphAe
	 m6AC//gSd50LH6lpmxlhU5hK/CQfrJxpRzKADzxsdFwvVHdbt5Tn0zM2uC92MYXQ++g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dx0P/nsK";
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8A5B11F00893
	for <syzbot@kernel.org>; Thu,  3 Dec 2026 12:17:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dx0P/nsK
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 8A5B11F00893
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5127c7abd5so2188550166b.3
        for <syzbot@kernel.org>; Thu, 03 Dec 2026 04:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300257; x=1796905057; darn=kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1U+FIuLsN6f/YyL6nWlfJwDpfTKtWC7TrYtALO2tOKU=;
        b=dx0P/nsKebZ39hQprd8BY8JQgMluqFf/GNDnbs9a2cNsavctQVJaFMkmz1Q18tfClk
         wV//lY61jz33niDXaJVKq8s/SQEwEZXdDCumZX/fDtLxNqI4tVvtdGJJDeM9mqNQ+zQb
         g33iO6pd0nwCdHiLaRoUDHPfiPFLj/0x6bvmT4BICdlicYne4S6iLXh9hvuE42A9koPr
         5wPqBQKosR6Dkoi+BRsbMnxhi37PBlIm2KkKMh+NZnFF6NBOZQhLYgglglwldlilgTh/
         Db15Mud/MtzhCz7eamIOMFFJ4YaWSXqEGo2K4erMcI9TMMGZlKqphtkw8hnAxZhsQvt9
         I7zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300257; x=1796905057;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1U+FIuLsN6f/YyL6nWlfJwDpfTKtWC7TrYtALO2tOKU=;
        b=Nod9v1yQYs60/508BR5pWlYu6injttJojjd6HPNwRHxVcBe83G4ga6yBHBYzzvNd8K
         EYdsjWpvIK7j0VEpJbIPl1uxc3/GlhzOihR1BpIB2DyzEybJo5eObtktnPu5O6i7Jb5Q
         qgx/ZKM7JBHVL5MFesWGP4wp/T6eX7O2LZ2sa5Skv4Bjy/2k+LxW3xArA02vDRXy+8lv
         GM8t/3t893oG/Es4UryZHwAqfgbeKHSMHQErlZcEGQ9HX/woctzQWLO/Wf6mFtVllSxr
         dYFfkhLaTWbFaX+kfInrGnwI0ISVSuQxKWWCkd+ouHPDa9Wp0IZrvaTj0r+ZYYNQRRco
         v6zQ==
X-Gm-Message-State: APuU4Z/1UD8lIlopUVjWFyxLBf1TzK+uTbEODDSTehfhpGC2s4V/cmNa
	LdmIdrBnpgo0IOhK3JOebpP92isKLt8bQLyINP80oegZ2m8EmnORZLjf2s2vQf4t0aE=
X-Gm-Gg: AZFdTZepjM6vtSoxG6OkEbTXQZOk26oKbmYyc0gbJsQ+FXEWCPF/Xu3+wTXJSnA30Gj
	PnuyBIhuIU/9wSo9MMF4Gf0D97p1xggJXno8u3Fko1NC86K2QxD8O83P8nNcij3n+CJLtOxrhiX
	fZIS4XS1hpt1SNxDLU0GoMKhLPv8L8DqAmPbK/QZyetM5jZpGCPrAhjmWPvTH9f3AFc/D7wjpZm
	iljBN7PZPTAgbGf5D5scGqoqzQ8AA2u70tfyZWd1lXtTLyRc/ShBehRUIWsgyDhxpceR+Mnp/Qw
	/J4LaqRqT4rU3ctgrJASuY3RUIEy/mtLaPrqFjRm28kUB2/DLuz03iULG31iiR9+i+oHbXf+BGY
	Xf80hcoCdPlUpAu7KCWDE4PWghzeyTmS74LaWfjf5IcdphcKKQVZOzf9yLuLadoCcCIE+DdGKoD
	gOPlIw3SMn8KhSbBzflv/gK6YrVMYpuvObB4tcv4YB+kRjYrHiHUpKIYVKP9orciY4dv76OVVWL
	M5GaFDXlEU7Re+ArLFythPtoEk+WkDWvCF/gosbG+6a0Q2WkJ/Gfe501RWGbIYyyT4GiV51g0Lt
	681j7KPPYv7chqwhYv9VKpUUy5urOTeFj+1w9PbMoOriwtzGHzi/VF17pnW+hOZHnbWGsZS4dub
	+1NHM0IhQ5fgoRfZR10xLEss5cdvINpdYIVKfX/fWuStfONhFz47s06zxxubsNeACx7UOk0ca4A
	ySvEuZwEbecWPyZEPz3eWjgtN9fLSDptYh9BpBIID+QRIYlDmoEBSd5Xk8tKJ2budKWV+diSPwe
	73p17mrUz0=
X-Received: by 2002:a17:907:9584:b0:c34:e9fe:82ed with SMTP id a640c23a62f3a-c513a88223amr3343862566b.28.1796300256801;
        Thu, 03 Dec 2026 04:17:36 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc679bsm1466406466b.63.2026.12.03.04.17.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:17:36 -0800 (PST)
Message-ID: <9984ce79-c49b-4119-8890-89d8988bdfd0@gmail.com>
Date: Thu, 3 Dec 2026 13:17:35 +0100
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v2] ima: annotate iint->mutex per filesystem type and
 stacking depth
To: syzbot <syzbot@kernel.org>, syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
References: <c9ac2764-cb73-4ae0-a70d-109d40ba5b9d@mail.kernel.org>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <c9ac2764-cb73-4ae0-a70d-109d40ba5b9d@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/26/26 17:41, syzbot wrote:
> ima_iint_lockdep_annotate() currently assigns a global lockdep class
> ima_iint_mutex_key[depth] indexed solely by inode->i_sb->s_stack_depth.
> Consequently, all non-stacked filesystems (s_stack_depth == 0) share the
> same lockdep class for iint->mutex, allowing lockdep to falsely bridge lock
> dependencies across unrelated filesystems.
> 
> With a custom IMA FILE_CHECK policy measuring files across filesystems,
> lockdep observes a false circular dependency cycle between overlayfs, ext4,
> and sysfs: overlayfs directory creation links ovl_i_mutex_dir_key to ext4
> sb_writers, opening an ext4 file with O_TRUNC links sb_writers to
> ima_iint_mutex_key[0] in process_measurement(), opening /sys/power/resume
> with O_RDWR links the same ima_iint_mutex_key[0] to kernfs of->mutex via
> integrity_kernel_read(), and writing an overlayfs path to /sys/power/resume
> acquires ovl_i_mutex_dir_key while holding of->mutex in resume_store().
> 
> Fix this by adding per-filesystem-type lockdep keys
> i_ima_iint_key[FILESYSTEM_MAX_STACK_DEPTH + 1] (guarded by CONFIG_IMA) to
> struct file_system_type and updating ima_iint_lockdep_annotate() to set the
> class of iint->mutex to &sb->s_type->i_ima_iint_key[depth]. This isolates
> iint->mutex across unrelated filesystems, breaks the false cycle between
> ext4 and sysfs, and preserves distinct lockdep classes for each stacking
> layer (including nested overlayfs and pseudo-filesystems with s_stack_depth
> == FILESYSTEM_MAX_STACK_DEPTH).
> 
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+da1d15f707a556f6e48c@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=da1d15f707a556f6e48c
> Link: https://syzkaller.appspot.com/ai_job?id=f0feaef1-2d84-47cc-908f-143543aa7da9
> To: "Christian Brauner" <brauner@kernel.org>
> To: "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>
> To: "James Morris" <jmorris@namei.org>
> To: <linux-fsdevel@vger.kernel.org>
> To: <linux-integrity@vger.kernel.org>
> To: <linux-security-module@vger.kernel.org>
> To: "Paul Moore" <paul@paul-moore.com>
> To: "Roberto Sassu" <roberto.sassu@huawei.com>
> To: "Serge E. Hallyn" <serge@hallyn.com>
> To: "Alexander Viro" <viro@zeniv.linux.org.uk>
> To: "Mimi Zohar" <zohar@linux.ibm.com>
> Cc: "Eric Snowberg" <eric.snowberg@oracle.com>
> Cc: "Jan Kara" <jack@suse.cz>
> 
> ---
> v2:
> - Shortened the commit message by removing the quoted lockdep report and detailed lock chain walkthrough.
> - Removed Markdown backticks from the commit message.
> 
> v1:
> https://lore.kernel.org/all/3579fbbf-56d8-4607-b372-3ef99fd7b51a@mail.kernel.org/T/
> ---
> diff --git a/include/linux/fs.h b/include/linux/fs.h
> index 5b3a100ab..8fd02c303 100644
> --- a/include/linux/fs.h
> +++ b/include/linux/fs.h
> @@ -2323,6 +2323,9 @@ struct file_system_type {
>  	struct lock_class_key i_mutex_key;
>  	struct lock_class_key invalidate_lock_key;
>  	struct lock_class_key i_mutex_dir_key;
> +#ifdef CONFIG_IMA
> +	struct lock_class_key i_ima_iint_key[FILESYSTEM_MAX_STACK_DEPTH + 1];
> +#endif
>  
>  	struct lock_class_key d_lookup_key;
>  };
> diff --git a/security/integrity/ima/ima_iint.c b/security/integrity/ima/ima_iint.c
> index 00b249101..9372a2eec 100644
> --- a/security/integrity/ima/ima_iint.c
> +++ b/security/integrity/ima/ima_iint.c
> @@ -32,26 +32,26 @@ struct ima_iint_cache *ima_iint_find(struct inode *inode)
>  	return ima_inode_get_iint(inode);
>  }
>  
> -#define IMA_MAX_NESTING (FILESYSTEM_MAX_STACK_DEPTH + 1)
> -
>  /*
> - * It is not clear that IMA should be nested at all, but as long is it measures
> - * files both on overlayfs and on underlying fs, we need to annotate the iint
> - * mutex to avoid lockdep false positives related to IMA + overlayfs.
> - * See ovl_lockdep_annotate_inode_mutex_key() for more details.
> + * Annotate the iint mutex per filesystem type and stacking depth to avoid
> + * lockdep false positives across unrelated filesystems as well as between
> + * stacked filesystems (e.g. overlayfs, including nested overlayfs) and their
> + * underlying filesystems.
> + * See lockdep_annotate_inode_mutex_key() and
> + * ovl_lockdep_annotate_inode_mutex_key() for more details.
>   */
>  static inline void ima_iint_lockdep_annotate(struct ima_iint_cache *iint,
>  					     struct inode *inode)
>  {
>  #ifdef CONFIG_LOCKDEP
> -	static struct lock_class_key ima_iint_mutex_key[IMA_MAX_NESTING];
> -
> -	int depth = inode->i_sb->s_stack_depth;
> +	struct super_block *sb = inode->i_sb;
> +	struct file_system_type *type = sb->s_type;
> +	int depth = sb->s_stack_depth;
>  
> -	if (WARN_ON_ONCE(depth < 0 || depth >= IMA_MAX_NESTING))
> +	if (WARN_ON_ONCE(depth < 0 || depth > FILESYSTEM_MAX_STACK_DEPTH))
>  		depth = 0;
>  
> -	lockdep_set_class(&iint->mutex, &ima_iint_mutex_key[depth]);
> +	lockdep_set_class(&iint->mutex, &type->i_ima_iint_key[depth]);
>  #endif
>  }
>  
> 
> 
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
#syz upstream

-- 
Krystian Kaniewski
