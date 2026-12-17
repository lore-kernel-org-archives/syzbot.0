Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499209;
	b=AOkVPlZr1ZrKtmHP4PUR41EI0x7xtcpdHoOA1oM2zymfqSsCHw7opYGs/OBsaTqpMYQr
	 Fvg4M0bOqwSMrbes4/h/LZ3FViG5pyeHi0CreBGpAAfNJR7WSFdtv/+rs/Pp/dTF7zvEP
	 rVGq0oYeQwpqMDljRKUlF6j3iP/YFIm4CqBwCXW/XYACV5nytpWVN3D5DBH6VSNiRrqhj
	 qxH4SU6PuGQogZTs6AGtzYSubnZ9uodFHtUcrNmgj7glHN7i+Q916CPtiIuWMrp7Gr3Q5
	 mb0mriEsS6Y7d4k0YpBEZwgKD9I3JwTna0h4gr5VWt8v2SMwkED89PTyiPr/V262OQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499209;
	h=Received:Delivered-To:Received:DKIM-Signature:Message-ID:From:
	 Subject:Reply-To:To:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:Date;
	bh=MBypinN69PxVd1HduAa2B/zzxknC48lrvUEl0st2Ewc=;
	b=y66gM4BERYN+x/Z0YqAdV/++Yxr8K9Y/5/4rd8fHwH0GVXA5n92uuvl9JpMJlns1YrHN
	 SqU2IiLHKRVNcuWOdoJZi1Fd9UEr2OBZ9VvGSk+ew55ZbE+f/lcnb04OTc2B7xs2gqhMn
	 K0vxRy+Ht1L5kv5DfEaFnQ65R88G7fyYT+LXfm/DbOJIdEyk2VwK2gZy4MFDAqnu6ZQ+J
	 8Y0ibWrY85n1uZsdUBb92q1ZKbNG8CwsfQz+EsFyEHgE9ufPy1VDo8nfrwqdj3xY07oLC
	 J3MYtCFDG8cY+O7jEF486dV6R4vuF/YQPsJnYzJOUKMDhfLEpJrm6WPpYvB6Gy+EHnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9zaAS9Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D233F606A329
	for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 09:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9zaAS9Q
Received: by smtp.kernel.org (Postfix)
	id AD2A81F01564; Thu, 17 Dec 2026 09:20:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 831541F00936;
	Thu, 17 Dec 2026 09:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499209;
	bh=MBypinN69PxVd1HduAa2B/zzxknC48lrvUEl0st2Ewc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=O9zaAS9Qpc+WjtJZ6kbw+lL0KH+Cc43itU9bwT0/WVY20sJqLksS9zQrbcwFzqSCH
	 7IjiZOwwmVVgUFZLf/IQlinduxCf1VvVEXTT5uPiCwcEqUeV9PCPghkFaK7YzrnLgX
	 vP3Nho8XWbLNAre2BySwYg7+5kRqrDrca8xdxMxuOKHaSmM8B5qUPPLD/IkzWbPOu2
	 /Yo/izZF25JWaj/TuCjVyDWtxABzK9PqoLjiDthlbo67LxzFtwzSqaarCDf2UWY9S0
	 0wyNwohEP62jIT/wyqOe/y13AY44pLA5K/ZQwVKRMG77Q0swn4j1DUxqClNTAKraLU
	 YJOcX3AmmWDYg==
Message-ID: <sashiko-outbox-274879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
Reply-To: sashiko-reviews@lists.linux.dev
To: syzbot <syzbot@kernel.org>, linux-usb@vger.kernel.org
In-Reply-To: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
References: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 09:20:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: gadget: fsg_lun_open() still opens configfs/sysfs files
  and deadlocks
--

commit 56ec609832115fe197c55b66e043219834766efa
Author: Krystian Kaniewski <krystianmkaniewski@gmail.com>

usb: gadget: f_mass_storage: use kern_path() and file_open_root()

This commit resolves the backing file path in fsg_lun_open() with
kern_path(), checks that the inode is a regular file or block device,
and opens it with file_open_root() instead of filp_open().

Link: https://syzkaller.appspot.com/ai_job?id=3D51bc4b0c-018c-49b6-ba27-c5a=
411bdae5b

> diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/g=
adget/function/storage_common.c
> index 75831f2c7abeb..aa0b70f7fa32a 100644
> --- a/drivers/usb/gadget/function/storage_common.c
> +++ b/drivers/usb/gadget/function/storage_common.c

[ ... ]

> @@ -180,23 +181,38 @@ int fsg_lun_open(struct fsg_lun *curlun, const char=
 *filename)
>  {
>  	int				ro;
>  	struct file			*filp =3D NULL;
> -	int				rc =3D -EINVAL;
> +	int				rc;
>  	struct inode			*inode =3D NULL;
> +	struct path			path;
>  	loff_t				size;
>  	loff_t				num_sectors;
>  	loff_t				min_sectors;
>  	unsigned int			blkbits;
>  	unsigned int			blksize;
> =20
> +	rc =3D kern_path(filename, LOOKUP_FOLLOW, &path);
> +	if (rc) {
> +		LINFO(curlun, "unable to open backing file: %s\n", filename);
> +		return rc;
> +	}
> +
> +	inode =3D d_backing_inode(path.dentry);
> +	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode)) {
> +		LINFO(curlun, "invalid file type: %s\n", filename);
> +		path_put(&path);
> +		return -EINVAL;
> +	}
> +
>  	/* R/W if we can, R/O if we must */
>  	ro =3D curlun->initially_ro;
>  	if (!ro) {
> -		filp =3D filp_open(filename, O_RDWR | O_LARGEFILE, 0);
> +		filp =3D file_open_root(&path, "", O_RDWR | O_LARGEFILE, 0);
>  		if (PTR_ERR(filp) =3D=3D -EROFS || PTR_ERR(filp) =3D=3D -EACCES)
>  			ro =3D 1;
>  	}
>  	if (ro)
> -		filp =3D filp_open(filename, O_RDONLY | O_LARGEFILE, 0);
> +		filp =3D file_open_root(&path, "", O_RDONLY | O_LARGEFILE, 0);
> +	path_put(&path);

[Severity: Medium]
Can fsg_lun_open() still open configfs attributes and deadlock on
frag->frag_sem?

Configfs attribute inodes are created as S_IFREG with i_size set to
PAGE_SIZE, so they pass the S_ISREG() check and are opened synchronously
by file_open_root().

CPU0                                CPU1
flush_write_buffer()
  down_read(&frag->frag_sem)
                                    configfs_unregister_group()
                                      down_write(&frag->frag_sem)
  fsg_store_file()
    fsg_lun_open()
      file_open_root()
        __configfs_open_file()
          down_read(&frag->frag_sem)  <-- deadlocks behind writer

Because rw_semaphore read locks are non-recursive and all configfs
fragments share one lockdep class, writing a configfs attribute path to
lun.0/file triggers a lockdep warning immediately and deadlocks against a
concurrent configfs_rmdir() or configfs_unregister_group().

The same recursion happens on sysfs, where kernfs_fop_write_iter() holds
kernfs_get_active_of() while kernfs_fop_open() calls kernfs_get_active().
When no writer races, fsg_lun_open() attaches the virtual attribute file
as curlun->filp, pinning the owning module via try_module_get().

Passing an empty filename to file_open_root() also relies on an
undocumented VFS LAST_ROOT short-circuit in open_last_lookups() to skip
mnt_want_write().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/f403ecb8-069a-4a9a-=
b676-70d8f92c872e@mail.kernel.org?part=3D1
